import SceneKit
import UIKit

/// Soft HT SoftMintRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMintRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHLBlooms(on: root)
        addAHLStems(on: root)
        addAHLLeaves(on: root)
        addAHLBees(on: root)
        addAHLDew(on: root)
        addAHLGrass(on: root)
        addAHLButterfly(on: root)
        addAHLStone(on: root)
        addAHLSoil(on: root)
        addAHLCloth(on: root)
        addAHLBase(on: root)
        addAHLShadow(on: root)
        polishSoftMintRowMossCrestMaterials(on: root)
    }

    private static func addAHLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHLBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMintRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHLStems(on root: SCNNode) {
        if root.childNode(withName: "htAHLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHLStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMintRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHLLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMintRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHLBees(on root: SCNNode) {
        if root.childNode(withName: "htAHLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHLBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMintRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHLDew(on root: SCNNode) {
        if root.childNode(withName: "htAHLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHLDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMintRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHLGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHLGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMintRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHLButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMintRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHLStone(on root: SCNNode) {
        if root.childNode(withName: "htAHLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHLStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMintRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHLSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHLSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMintRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHLCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHLCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMintRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHLBase(on root: SCNNode) {
        if root.childNode(withName: "htAHLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHLBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMintRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHLShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHLShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMintRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMintRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
