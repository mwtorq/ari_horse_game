import SceneKit
import UIKit

/// Soft HT SoftCommaWingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCommaWingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYneBlooms(on: root)
        addYneStems(on: root)
        addYneLeaves(on: root)
        addYneBees(on: root)
        addYneDew(on: root)
        addYneGrass(on: root)
        addYneButterfly(on: root)
        addYneStone(on: root)
        addYneSoil(on: root)
        addYneCloth(on: root)
        addYneBase(on: root)
        addYneShadow(on: root)
        polishSoftCommaWingMossCrestMaterials(on: root)
    }

    private static func addYneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYneBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCommaWingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYneStems(on root: SCNNode) {
        if root.childNode(withName: "htYneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYneStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCommaWingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYneLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCommaWingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYneBees(on root: SCNNode) {
        if root.childNode(withName: "htYneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYneBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCommaWingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYneDew(on root: SCNNode) {
        if root.childNode(withName: "htYneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYneDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCommaWingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYneGrass(on root: SCNNode) {
        if root.childNode(withName: "htYneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYneGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCommaWingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYneButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCommaWingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYneStone(on root: SCNNode) {
        if root.childNode(withName: "htYneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYneStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCommaWingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYneSoil(on root: SCNNode) {
        if root.childNode(withName: "htYneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYneSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCommaWingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYneCloth(on root: SCNNode) {
        if root.childNode(withName: "htYneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYneCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCommaWingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYneBase(on root: SCNNode) {
        if root.childNode(withName: "htYneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYneBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCommaWingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYneShadow(on root: SCNNode) {
        if root.childNode(withName: "htYneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYneShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCommaWingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCommaWingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
