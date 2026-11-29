import SceneKit
import UIKit

/// Soft HT SoftPorciniCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPorciniCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPrcBlooms(on: root)
        addPrcStems(on: root)
        addPrcLeaves(on: root)
        addPrcBees(on: root)
        addPrcDew(on: root)
        addPrcGrass(on: root)
        addPrcButterfly(on: root)
        addPrcStone(on: root)
        addPrcSoil(on: root)
        addPrcCloth(on: root)
        addPrcBase(on: root)
        addPrcShadow(on: root)
        polishSoftPorciniCrestMaterials(on: root)
    }

    private static func addPrcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPrcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrcBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPorciniCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrcStems(on root: SCNNode) {
        if root.childNode(withName: "htPrcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrcStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPorciniCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPrcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPrcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrcLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPorciniCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPrcBees(on root: SCNNode) {
        if root.childNode(withName: "htPrcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrcBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPorciniCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrcDew(on root: SCNNode) {
        if root.childNode(withName: "htPrcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrcDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPorciniCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPrcGrass(on root: SCNNode) {
        if root.childNode(withName: "htPrcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrcGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPorciniCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPrcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPrcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrcButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPorciniCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrcStone(on root: SCNNode) {
        if root.childNode(withName: "htPrcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrcStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPorciniCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPrcSoil(on root: SCNNode) {
        if root.childNode(withName: "htPrcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrcSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPorciniCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPrcCloth(on root: SCNNode) {
        if root.childNode(withName: "htPrcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrcCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPorciniCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPrcBase(on root: SCNNode) {
        if root.childNode(withName: "htPrcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrcBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPorciniCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPrcShadow(on root: SCNNode) {
        if root.childNode(withName: "htPrcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrcShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPorciniCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPorciniCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
