import SceneKit
import UIKit

/// Soft HT SoftCladoniaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCladoniaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addClcBlooms(on: root)
        addClcStems(on: root)
        addClcLeaves(on: root)
        addClcBees(on: root)
        addClcDew(on: root)
        addClcGrass(on: root)
        addClcButterfly(on: root)
        addClcStone(on: root)
        addClcSoil(on: root)
        addClcCloth(on: root)
        addClcBase(on: root)
        addClcShadow(on: root)
        polishSoftCladoniaCrestMaterials(on: root)
    }

    private static func addClcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htClcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClcBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCladoniaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClcStems(on root: SCNNode) {
        if root.childNode(withName: "htClcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClcStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCladoniaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htClcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClcLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCladoniaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addClcBees(on root: SCNNode) {
        if root.childNode(withName: "htClcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClcBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCladoniaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClcDew(on root: SCNNode) {
        if root.childNode(withName: "htClcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClcDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCladoniaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addClcGrass(on root: SCNNode) {
        if root.childNode(withName: "htClcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClcGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCladoniaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addClcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htClcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClcButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCladoniaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClcStone(on root: SCNNode) {
        if root.childNode(withName: "htClcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClcStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCladoniaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClcSoil(on root: SCNNode) {
        if root.childNode(withName: "htClcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClcSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCladoniaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClcCloth(on root: SCNNode) {
        if root.childNode(withName: "htClcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClcCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCladoniaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClcBase(on root: SCNNode) {
        if root.childNode(withName: "htClcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClcBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCladoniaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClcShadow(on root: SCNNode) {
        if root.childNode(withName: "htClcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClcShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCladoniaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCladoniaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
