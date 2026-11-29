import SceneKit
import UIKit

/// Soft HT SoftMistingBathMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMistingBathMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSSBlooms(on: root)
        addDSSStems(on: root)
        addDSSLeaves(on: root)
        addDSSBees(on: root)
        addDSSDew(on: root)
        addDSSGrass(on: root)
        addDSSButterfly(on: root)
        addDSSStone(on: root)
        addDSSSoil(on: root)
        addDSSCloth(on: root)
        addDSSBase(on: root)
        addDSSShadow(on: root)
        polishSoftMistingBathMossCrestMaterials(on: root)
    }

    private static func addDSSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMistingBathMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSSStems(on root: SCNNode) {
        if root.childNode(withName: "htDSSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMistingBathMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMistingBathMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSSBees(on root: SCNNode) {
        if root.childNode(withName: "htDSSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMistingBathMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSSDew(on root: SCNNode) {
        if root.childNode(withName: "htDSSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMistingBathMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMistingBathMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMistingBathMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSSStone(on root: SCNNode) {
        if root.childNode(withName: "htDSSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMistingBathMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMistingBathMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMistingBathMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSSBase(on root: SCNNode) {
        if root.childNode(withName: "htDSSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMistingBathMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMistingBathMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMistingBathMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
