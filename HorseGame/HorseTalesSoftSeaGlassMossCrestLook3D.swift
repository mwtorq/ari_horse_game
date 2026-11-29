import SceneKit
import UIKit

/// Soft HT SoftSeaGlassMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeaGlassMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJleBlooms(on: root)
        addJleStems(on: root)
        addJleLeaves(on: root)
        addJleBees(on: root)
        addJleDew(on: root)
        addJleGrass(on: root)
        addJleButterfly(on: root)
        addJleStone(on: root)
        addJleSoil(on: root)
        addJleCloth(on: root)
        addJleBase(on: root)
        addJleShadow(on: root)
        polishSoftSeaGlassMossCrestMaterials(on: root)
    }

    private static func addJleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJleBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeaGlassMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJleStems(on root: SCNNode) {
        if root.childNode(withName: "htJleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJleStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeaGlassMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJleLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeaGlassMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJleBees(on root: SCNNode) {
        if root.childNode(withName: "htJleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJleBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeaGlassMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJleDew(on root: SCNNode) {
        if root.childNode(withName: "htJleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJleDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeaGlassMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJleGrass(on root: SCNNode) {
        if root.childNode(withName: "htJleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJleGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeaGlassMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJleButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeaGlassMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJleStone(on root: SCNNode) {
        if root.childNode(withName: "htJleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJleStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeaGlassMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJleSoil(on root: SCNNode) {
        if root.childNode(withName: "htJleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJleSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeaGlassMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJleCloth(on root: SCNNode) {
        if root.childNode(withName: "htJleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJleCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeaGlassMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJleBase(on root: SCNNode) {
        if root.childNode(withName: "htJleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJleBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeaGlassMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJleShadow(on root: SCNNode) {
        if root.childNode(withName: "htJleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJleShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSeaGlassMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeaGlassMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
