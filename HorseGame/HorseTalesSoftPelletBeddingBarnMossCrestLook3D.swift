import SceneKit
import UIKit

/// Soft HT SoftPelletBeddingBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPelletBeddingBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQLBlooms(on: root)
        addFQLStems(on: root)
        addFQLLeaves(on: root)
        addFQLBees(on: root)
        addFQLDew(on: root)
        addFQLGrass(on: root)
        addFQLButterfly(on: root)
        addFQLStone(on: root)
        addFQLSoil(on: root)
        addFQLCloth(on: root)
        addFQLBase(on: root)
        addFQLShadow(on: root)
        polishSoftPelletBeddingBarnMossCrestMaterials(on: root)
    }

    private static func addFQLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPelletBeddingBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQLStems(on root: SCNNode) {
        if root.childNode(withName: "htFQLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPelletBeddingBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPelletBeddingBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQLBees(on root: SCNNode) {
        if root.childNode(withName: "htFQLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPelletBeddingBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQLDew(on root: SCNNode) {
        if root.childNode(withName: "htFQLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPelletBeddingBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPelletBeddingBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPelletBeddingBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQLStone(on root: SCNNode) {
        if root.childNode(withName: "htFQLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPelletBeddingBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPelletBeddingBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPelletBeddingBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQLBase(on root: SCNNode) {
        if root.childNode(withName: "htFQLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPelletBeddingBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPelletBeddingBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPelletBeddingBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
