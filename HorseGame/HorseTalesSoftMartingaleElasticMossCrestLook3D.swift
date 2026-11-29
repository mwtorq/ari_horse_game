import SceneKit
import UIKit

/// Soft HT SoftMartingaleElasticMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleElasticMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYTBlooms(on: root)
        addHYTStems(on: root)
        addHYTLeaves(on: root)
        addHYTBees(on: root)
        addHYTDew(on: root)
        addHYTGrass(on: root)
        addHYTButterfly(on: root)
        addHYTStone(on: root)
        addHYTSoil(on: root)
        addHYTCloth(on: root)
        addHYTBase(on: root)
        addHYTShadow(on: root)
        polishSoftMartingaleElasticMossCrestMaterials(on: root)
    }

    private static func addHYTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleElasticMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYTStems(on root: SCNNode) {
        if root.childNode(withName: "htHYTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleElasticMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleElasticMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYTBees(on root: SCNNode) {
        if root.childNode(withName: "htHYTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleElasticMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYTDew(on root: SCNNode) {
        if root.childNode(withName: "htHYTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleElasticMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleElasticMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleElasticMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYTStone(on root: SCNNode) {
        if root.childNode(withName: "htHYTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleElasticMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartingaleElasticMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartingaleElasticMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYTBase(on root: SCNNode) {
        if root.childNode(withName: "htHYTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartingaleElasticMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartingaleElasticMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleElasticMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
