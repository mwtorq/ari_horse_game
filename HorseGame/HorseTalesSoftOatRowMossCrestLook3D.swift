import SceneKit
import UIKit

/// Soft HT SoftOatRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOatRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADTBlooms(on: root)
        addADTStems(on: root)
        addADTLeaves(on: root)
        addADTBees(on: root)
        addADTDew(on: root)
        addADTGrass(on: root)
        addADTButterfly(on: root)
        addADTStone(on: root)
        addADTSoil(on: root)
        addADTCloth(on: root)
        addADTBase(on: root)
        addADTShadow(on: root)
        polishSoftOatRowMossCrestMaterials(on: root)
    }

    private static func addADTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADTBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softOatRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADTStems(on root: SCNNode) {
        if root.childNode(withName: "htADTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADTStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softOatRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADTLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softOatRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADTBees(on root: SCNNode) {
        if root.childNode(withName: "htADTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADTBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softOatRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADTDew(on root: SCNNode) {
        if root.childNode(withName: "htADTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADTDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softOatRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADTGrass(on root: SCNNode) {
        if root.childNode(withName: "htADTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADTGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softOatRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADTButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softOatRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADTStone(on root: SCNNode) {
        if root.childNode(withName: "htADTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADTStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softOatRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADTSoil(on root: SCNNode) {
        if root.childNode(withName: "htADTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADTSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOatRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADTCloth(on root: SCNNode) {
        if root.childNode(withName: "htADTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADTCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOatRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADTBase(on root: SCNNode) {
        if root.childNode(withName: "htADTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADTBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOatRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADTShadow(on root: SCNNode) {
        if root.childNode(withName: "htADTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADTShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOatRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOatRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
