import SceneKit
import UIKit

/// Soft HT SoftGuitarStrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGuitarStrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHkuBlooms(on: root)
        addHkuStems(on: root)
        addHkuLeaves(on: root)
        addHkuBees(on: root)
        addHkuDew(on: root)
        addHkuGrass(on: root)
        addHkuButterfly(on: root)
        addHkuStone(on: root)
        addHkuSoil(on: root)
        addHkuCloth(on: root)
        addHkuBase(on: root)
        addHkuShadow(on: root)
        polishSoftGuitarStrapMossCrestMaterials(on: root)
    }

    private static func addHkuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHkuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkuBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGuitarStrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHkuStems(on root: SCNNode) {
        if root.childNode(withName: "htHkuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkuStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGuitarStrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHkuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHkuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkuLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGuitarStrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHkuBees(on root: SCNNode) {
        if root.childNode(withName: "htHkuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkuBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGuitarStrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHkuDew(on root: SCNNode) {
        if root.childNode(withName: "htHkuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkuDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGuitarStrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHkuGrass(on root: SCNNode) {
        if root.childNode(withName: "htHkuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkuGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGuitarStrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHkuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHkuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkuButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGuitarStrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHkuStone(on root: SCNNode) {
        if root.childNode(withName: "htHkuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkuStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGuitarStrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHkuSoil(on root: SCNNode) {
        if root.childNode(withName: "htHkuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkuSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGuitarStrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHkuCloth(on root: SCNNode) {
        if root.childNode(withName: "htHkuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkuCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGuitarStrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHkuBase(on root: SCNNode) {
        if root.childNode(withName: "htHkuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkuBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGuitarStrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHkuShadow(on root: SCNNode) {
        if root.childNode(withName: "htHkuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHkuShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGuitarStrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGuitarStrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
