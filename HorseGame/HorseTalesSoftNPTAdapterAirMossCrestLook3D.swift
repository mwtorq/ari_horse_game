import SceneKit
import UIKit

/// Soft HT SoftNPTAdapterAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNPTAdapterAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMTBlooms(on: root)
        addEMTStems(on: root)
        addEMTLeaves(on: root)
        addEMTBees(on: root)
        addEMTDew(on: root)
        addEMTGrass(on: root)
        addEMTButterfly(on: root)
        addEMTStone(on: root)
        addEMTSoil(on: root)
        addEMTCloth(on: root)
        addEMTBase(on: root)
        addEMTShadow(on: root)
        polishSoftNPTAdapterAirMossCrestMaterials(on: root)
    }

    private static func addEMTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softNPTAdapterAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMTStems(on root: SCNNode) {
        if root.childNode(withName: "htEMTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softNPTAdapterAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softNPTAdapterAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMTBees(on root: SCNNode) {
        if root.childNode(withName: "htEMTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softNPTAdapterAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMTDew(on root: SCNNode) {
        if root.childNode(withName: "htEMTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softNPTAdapterAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMTGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softNPTAdapterAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softNPTAdapterAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMTStone(on root: SCNNode) {
        if root.childNode(withName: "htEMTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softNPTAdapterAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMTSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNPTAdapterAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMTCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNPTAdapterAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMTBase(on root: SCNNode) {
        if root.childNode(withName: "htEMTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNPTAdapterAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMTShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNPTAdapterAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNPTAdapterAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
