import SceneKit
import UIKit

/// Soft HT SoftSkipperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSkipperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQneBlooms(on: root)
        addQneStems(on: root)
        addQneLeaves(on: root)
        addQneBees(on: root)
        addQneDew(on: root)
        addQneGrass(on: root)
        addQneButterfly(on: root)
        addQneStone(on: root)
        addQneSoil(on: root)
        addQneCloth(on: root)
        addQneBase(on: root)
        addQneShadow(on: root)
        polishSoftSkipperMossCrestMaterials(on: root)
    }

    private static func addQneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQneBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSkipperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQneStems(on root: SCNNode) {
        if root.childNode(withName: "htQneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQneStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSkipperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQneLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSkipperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQneBees(on root: SCNNode) {
        if root.childNode(withName: "htQneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQneBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSkipperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQneDew(on root: SCNNode) {
        if root.childNode(withName: "htQneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQneDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSkipperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQneGrass(on root: SCNNode) {
        if root.childNode(withName: "htQneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQneGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSkipperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQneButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSkipperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQneStone(on root: SCNNode) {
        if root.childNode(withName: "htQneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQneStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSkipperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQneSoil(on root: SCNNode) {
        if root.childNode(withName: "htQneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQneSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkipperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQneCloth(on root: SCNNode) {
        if root.childNode(withName: "htQneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQneCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkipperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQneBase(on root: SCNNode) {
        if root.childNode(withName: "htQneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQneBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkipperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQneShadow(on root: SCNNode) {
        if root.childNode(withName: "htQneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQneShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSkipperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSkipperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
