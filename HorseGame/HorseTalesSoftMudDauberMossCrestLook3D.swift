import SceneKit
import UIKit

/// Soft HT SoftMudDauberMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMudDauberMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFhxBlooms(on: root)
        addFhxStems(on: root)
        addFhxLeaves(on: root)
        addFhxBees(on: root)
        addFhxDew(on: root)
        addFhxGrass(on: root)
        addFhxButterfly(on: root)
        addFhxStone(on: root)
        addFhxSoil(on: root)
        addFhxCloth(on: root)
        addFhxBase(on: root)
        addFhxShadow(on: root)
        polishSoftMudDauberMossCrestMaterials(on: root)
    }

    private static func addFhxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFhxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhxBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMudDauberMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFhxStems(on root: SCNNode) {
        if root.childNode(withName: "htFhxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhxStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMudDauberMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFhxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFhxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhxLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMudDauberMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFhxBees(on root: SCNNode) {
        if root.childNode(withName: "htFhxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhxBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMudDauberMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFhxDew(on root: SCNNode) {
        if root.childNode(withName: "htFhxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhxDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMudDauberMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFhxGrass(on root: SCNNode) {
        if root.childNode(withName: "htFhxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhxGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMudDauberMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFhxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFhxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhxButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMudDauberMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFhxStone(on root: SCNNode) {
        if root.childNode(withName: "htFhxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhxStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMudDauberMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFhxSoil(on root: SCNNode) {
        if root.childNode(withName: "htFhxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhxSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMudDauberMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFhxCloth(on root: SCNNode) {
        if root.childNode(withName: "htFhxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhxCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMudDauberMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFhxBase(on root: SCNNode) {
        if root.childNode(withName: "htFhxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhxBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMudDauberMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFhxShadow(on root: SCNNode) {
        if root.childNode(withName: "htFhxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFhxShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMudDauberMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMudDauberMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
