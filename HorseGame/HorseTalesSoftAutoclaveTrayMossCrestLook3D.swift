import SceneKit
import UIKit

/// Soft HT SoftAutoclaveTrayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAutoclaveTrayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLTBlooms(on: root)
        addCLTStems(on: root)
        addCLTLeaves(on: root)
        addCLTBees(on: root)
        addCLTDew(on: root)
        addCLTGrass(on: root)
        addCLTButterfly(on: root)
        addCLTStone(on: root)
        addCLTSoil(on: root)
        addCLTCloth(on: root)
        addCLTBase(on: root)
        addCLTShadow(on: root)
        polishSoftAutoclaveTrayMossCrestMaterials(on: root)
    }

    private static func addCLTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLTBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAutoclaveTrayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLTStems(on root: SCNNode) {
        if root.childNode(withName: "htCLTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLTStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAutoclaveTrayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLTLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAutoclaveTrayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLTBees(on root: SCNNode) {
        if root.childNode(withName: "htCLTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLTBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAutoclaveTrayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLTDew(on root: SCNNode) {
        if root.childNode(withName: "htCLTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLTDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAutoclaveTrayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLTGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAutoclaveTrayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLTButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAutoclaveTrayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLTStone(on root: SCNNode) {
        if root.childNode(withName: "htCLTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLTStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAutoclaveTrayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLTSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAutoclaveTrayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLTCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAutoclaveTrayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLTBase(on root: SCNNode) {
        if root.childNode(withName: "htCLTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLTBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAutoclaveTrayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLTShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAutoclaveTrayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAutoclaveTrayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
