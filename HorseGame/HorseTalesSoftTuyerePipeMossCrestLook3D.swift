import SceneKit
import UIKit

/// Soft HT SoftTuyerePipeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTuyerePipeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDLBlooms(on: root)
        addCDLStems(on: root)
        addCDLLeaves(on: root)
        addCDLBees(on: root)
        addCDLDew(on: root)
        addCDLGrass(on: root)
        addCDLButterfly(on: root)
        addCDLStone(on: root)
        addCDLSoil(on: root)
        addCDLCloth(on: root)
        addCDLBase(on: root)
        addCDLShadow(on: root)
        polishSoftTuyerePipeMossCrestMaterials(on: root)
    }

    private static func addCDLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDLBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTuyerePipeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDLStems(on root: SCNNode) {
        if root.childNode(withName: "htCDLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDLStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTuyerePipeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDLLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTuyerePipeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDLBees(on root: SCNNode) {
        if root.childNode(withName: "htCDLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDLBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTuyerePipeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDLDew(on root: SCNNode) {
        if root.childNode(withName: "htCDLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDLDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTuyerePipeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDLGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTuyerePipeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDLButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTuyerePipeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDLStone(on root: SCNNode) {
        if root.childNode(withName: "htCDLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDLStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTuyerePipeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDLSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTuyerePipeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDLCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTuyerePipeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDLBase(on root: SCNNode) {
        if root.childNode(withName: "htCDLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDLBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTuyerePipeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDLShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTuyerePipeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTuyerePipeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
