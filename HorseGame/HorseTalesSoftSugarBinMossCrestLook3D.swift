import SceneKit
import UIKit

/// Soft HT SoftSugarBinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSugarBinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDULBlooms(on: root)
        addDULStems(on: root)
        addDULLeaves(on: root)
        addDULBees(on: root)
        addDULDew(on: root)
        addDULGrass(on: root)
        addDULButterfly(on: root)
        addDULStone(on: root)
        addDULSoil(on: root)
        addDULCloth(on: root)
        addDULBase(on: root)
        addDULShadow(on: root)
        polishSoftSugarBinMossCrestMaterials(on: root)
    }

    private static func addDULBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDULBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDULBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSugarBinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDULStems(on root: SCNNode) {
        if root.childNode(withName: "htDULStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDULStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSugarBinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDULLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDULLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDULLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSugarBinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDULBees(on root: SCNNode) {
        if root.childNode(withName: "htDULBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDULBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSugarBinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDULDew(on root: SCNNode) {
        if root.childNode(withName: "htDULDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDULDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSugarBinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDULGrass(on root: SCNNode) {
        if root.childNode(withName: "htDULGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDULGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSugarBinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDULButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDULButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDULButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSugarBinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDULStone(on root: SCNNode) {
        if root.childNode(withName: "htDULStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDULStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSugarBinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDULSoil(on root: SCNNode) {
        if root.childNode(withName: "htDULSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDULSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSugarBinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDULCloth(on root: SCNNode) {
        if root.childNode(withName: "htDULCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDULCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSugarBinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDULBase(on root: SCNNode) {
        if root.childNode(withName: "htDULBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDULBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSugarBinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDULShadow(on root: SCNNode) {
        if root.childNode(withName: "htDULShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDULShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSugarBinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSugarBinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
