import SceneKit
import UIKit

/// Soft HT SoftSexBoltMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSexBoltMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPLBlooms(on: root)
        addCPLStems(on: root)
        addCPLLeaves(on: root)
        addCPLBees(on: root)
        addCPLDew(on: root)
        addCPLGrass(on: root)
        addCPLButterfly(on: root)
        addCPLStone(on: root)
        addCPLSoil(on: root)
        addCPLCloth(on: root)
        addCPLBase(on: root)
        addCPLShadow(on: root)
        polishSoftSexBoltMossCrestMaterials(on: root)
    }

    private static func addCPLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPLBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSexBoltMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPLStems(on root: SCNNode) {
        if root.childNode(withName: "htCPLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPLStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSexBoltMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPLLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSexBoltMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPLBees(on root: SCNNode) {
        if root.childNode(withName: "htCPLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPLBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSexBoltMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPLDew(on root: SCNNode) {
        if root.childNode(withName: "htCPLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPLDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSexBoltMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPLGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSexBoltMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPLButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSexBoltMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPLStone(on root: SCNNode) {
        if root.childNode(withName: "htCPLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPLStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSexBoltMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPLSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSexBoltMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPLCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSexBoltMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPLBase(on root: SCNNode) {
        if root.childNode(withName: "htCPLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPLBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSexBoltMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPLShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSexBoltMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSexBoltMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
