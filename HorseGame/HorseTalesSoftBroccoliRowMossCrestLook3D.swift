import SceneKit
import UIKit

/// Soft HT SoftBroccoliRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBroccoliRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAIRBlooms(on: root)
        addAIRStems(on: root)
        addAIRLeaves(on: root)
        addAIRBees(on: root)
        addAIRDew(on: root)
        addAIRGrass(on: root)
        addAIRButterfly(on: root)
        addAIRStone(on: root)
        addAIRSoil(on: root)
        addAIRCloth(on: root)
        addAIRBase(on: root)
        addAIRShadow(on: root)
        polishSoftBroccoliRowMossCrestMaterials(on: root)
    }

    private static func addAIRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAIRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIRBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBroccoliRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIRStems(on root: SCNNode) {
        if root.childNode(withName: "htAIRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIRStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBroccoliRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAIRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIRLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBroccoliRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAIRBees(on root: SCNNode) {
        if root.childNode(withName: "htAIRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIRBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBroccoliRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIRDew(on root: SCNNode) {
        if root.childNode(withName: "htAIRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIRDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBroccoliRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAIRGrass(on root: SCNNode) {
        if root.childNode(withName: "htAIRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIRGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBroccoliRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAIRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAIRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIRButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBroccoliRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIRStone(on root: SCNNode) {
        if root.childNode(withName: "htAIRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIRStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBroccoliRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIRSoil(on root: SCNNode) {
        if root.childNode(withName: "htAIRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIRSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBroccoliRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIRCloth(on root: SCNNode) {
        if root.childNode(withName: "htAIRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIRCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBroccoliRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIRBase(on root: SCNNode) {
        if root.childNode(withName: "htAIRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIRBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBroccoliRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIRShadow(on root: SCNNode) {
        if root.childNode(withName: "htAIRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIRShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBroccoliRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBroccoliRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
