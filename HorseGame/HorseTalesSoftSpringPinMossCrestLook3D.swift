import SceneKit
import UIKit

/// Soft HT SoftSpringPinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpringPinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQIBlooms(on: root)
        addCQIStems(on: root)
        addCQILeaves(on: root)
        addCQIBees(on: root)
        addCQIDew(on: root)
        addCQIGrass(on: root)
        addCQIButterfly(on: root)
        addCQIStone(on: root)
        addCQISoil(on: root)
        addCQICloth(on: root)
        addCQIBase(on: root)
        addCQIShadow(on: root)
        polishSoftSpringPinMossCrestMaterials(on: root)
    }

    private static func addCQIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpringPinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQIStems(on root: SCNNode) {
        if root.childNode(withName: "htCQIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpringPinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpringPinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQIBees(on root: SCNNode) {
        if root.childNode(withName: "htCQIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpringPinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQIDew(on root: SCNNode) {
        if root.childNode(withName: "htCQIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpringPinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpringPinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpringPinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQIStone(on root: SCNNode) {
        if root.childNode(withName: "htCQIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpringPinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQISoil(on root: SCNNode) {
        if root.childNode(withName: "htCQISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpringPinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQICloth(on root: SCNNode) {
        if root.childNode(withName: "htCQICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpringPinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQIBase(on root: SCNNode) {
        if root.childNode(withName: "htCQIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpringPinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpringPinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpringPinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
