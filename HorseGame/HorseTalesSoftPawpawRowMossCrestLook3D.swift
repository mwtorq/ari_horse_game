import SceneKit
import UIKit

/// Soft HT SoftPawpawRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPawpawRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMLBlooms(on: root)
        addAMLStems(on: root)
        addAMLLeaves(on: root)
        addAMLBees(on: root)
        addAMLDew(on: root)
        addAMLGrass(on: root)
        addAMLButterfly(on: root)
        addAMLStone(on: root)
        addAMLSoil(on: root)
        addAMLCloth(on: root)
        addAMLBase(on: root)
        addAMLShadow(on: root)
        polishSoftPawpawRowMossCrestMaterials(on: root)
    }

    private static func addAMLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPawpawRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMLStems(on root: SCNNode) {
        if root.childNode(withName: "htAMLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPawpawRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPawpawRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMLBees(on root: SCNNode) {
        if root.childNode(withName: "htAMLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPawpawRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMLDew(on root: SCNNode) {
        if root.childNode(withName: "htAMLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPawpawRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMLGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPawpawRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPawpawRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMLStone(on root: SCNNode) {
        if root.childNode(withName: "htAMLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPawpawRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMLSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPawpawRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMLCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPawpawRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMLBase(on root: SCNNode) {
        if root.childNode(withName: "htAMLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPawpawRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMLShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPawpawRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPawpawRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
