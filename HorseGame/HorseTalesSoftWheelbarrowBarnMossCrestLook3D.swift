import SceneKit
import UIKit

/// Soft HT SoftWheelbarrowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWheelbarrowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQIBlooms(on: root)
        addFQIStems(on: root)
        addFQILeaves(on: root)
        addFQIBees(on: root)
        addFQIDew(on: root)
        addFQIGrass(on: root)
        addFQIButterfly(on: root)
        addFQIStone(on: root)
        addFQISoil(on: root)
        addFQICloth(on: root)
        addFQIBase(on: root)
        addFQIShadow(on: root)
        polishSoftWheelbarrowBarnMossCrestMaterials(on: root)
    }

    private static func addFQIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWheelbarrowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQIStems(on root: SCNNode) {
        if root.childNode(withName: "htFQIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWheelbarrowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWheelbarrowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQIBees(on root: SCNNode) {
        if root.childNode(withName: "htFQIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWheelbarrowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQIDew(on root: SCNNode) {
        if root.childNode(withName: "htFQIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWheelbarrowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWheelbarrowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWheelbarrowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQIStone(on root: SCNNode) {
        if root.childNode(withName: "htFQIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWheelbarrowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQISoil(on root: SCNNode) {
        if root.childNode(withName: "htFQISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWheelbarrowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQICloth(on root: SCNNode) {
        if root.childNode(withName: "htFQICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWheelbarrowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQIBase(on root: SCNNode) {
        if root.childNode(withName: "htFQIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWheelbarrowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWheelbarrowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWheelbarrowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
