import SceneKit
import UIKit

/// Soft HT SoftOrchardOrioleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOrchardOrioleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJHBlooms(on: root)
        addBJHStems(on: root)
        addBJHLeaves(on: root)
        addBJHBees(on: root)
        addBJHDew(on: root)
        addBJHGrass(on: root)
        addBJHButterfly(on: root)
        addBJHStone(on: root)
        addBJHSoil(on: root)
        addBJHCloth(on: root)
        addBJHBase(on: root)
        addBJHShadow(on: root)
        polishSoftOrchardOrioleMossCrestMaterials(on: root)
    }

    private static func addBJHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJHBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softOrchardOrioleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJHStems(on root: SCNNode) {
        if root.childNode(withName: "htBJHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJHStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softOrchardOrioleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJHLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softOrchardOrioleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJHBees(on root: SCNNode) {
        if root.childNode(withName: "htBJHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJHBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softOrchardOrioleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJHDew(on root: SCNNode) {
        if root.childNode(withName: "htBJHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJHDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softOrchardOrioleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJHGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softOrchardOrioleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJHButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softOrchardOrioleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJHStone(on root: SCNNode) {
        if root.childNode(withName: "htBJHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJHStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softOrchardOrioleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJHSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOrchardOrioleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJHCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOrchardOrioleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJHBase(on root: SCNNode) {
        if root.childNode(withName: "htBJHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJHBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOrchardOrioleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJHShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOrchardOrioleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOrchardOrioleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
