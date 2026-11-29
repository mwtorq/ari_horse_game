import SceneKit
import UIKit

/// Soft HT SoftHoldingBoxBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoldingBoxBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOLBlooms(on: root)
        addFOLStems(on: root)
        addFOLLeaves(on: root)
        addFOLBees(on: root)
        addFOLDew(on: root)
        addFOLGrass(on: root)
        addFOLButterfly(on: root)
        addFOLStone(on: root)
        addFOLSoil(on: root)
        addFOLCloth(on: root)
        addFOLBase(on: root)
        addFOLShadow(on: root)
        polishSoftHoldingBoxBarnMossCrestMaterials(on: root)
    }

    private static func addFOLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoldingBoxBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOLStems(on root: SCNNode) {
        if root.childNode(withName: "htFOLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoldingBoxBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoldingBoxBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOLBees(on root: SCNNode) {
        if root.childNode(withName: "htFOLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoldingBoxBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOLDew(on root: SCNNode) {
        if root.childNode(withName: "htFOLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoldingBoxBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoldingBoxBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoldingBoxBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOLStone(on root: SCNNode) {
        if root.childNode(withName: "htFOLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoldingBoxBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFOLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoldingBoxBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFOLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoldingBoxBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOLBase(on root: SCNNode) {
        if root.childNode(withName: "htFOLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoldingBoxBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoldingBoxBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoldingBoxBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
