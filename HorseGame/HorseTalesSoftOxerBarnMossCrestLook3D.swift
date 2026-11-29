import SceneKit
import UIKit

/// Soft HT SoftOxerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOxerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNSBlooms(on: root)
        addFNSStems(on: root)
        addFNSLeaves(on: root)
        addFNSBees(on: root)
        addFNSDew(on: root)
        addFNSGrass(on: root)
        addFNSButterfly(on: root)
        addFNSStone(on: root)
        addFNSSoil(on: root)
        addFNSCloth(on: root)
        addFNSBase(on: root)
        addFNSShadow(on: root)
        polishSoftOxerBarnMossCrestMaterials(on: root)
    }

    private static func addFNSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softOxerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNSStems(on root: SCNNode) {
        if root.childNode(withName: "htFNSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softOxerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softOxerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNSBees(on root: SCNNode) {
        if root.childNode(withName: "htFNSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softOxerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNSDew(on root: SCNNode) {
        if root.childNode(withName: "htFNSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softOxerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softOxerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softOxerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNSStone(on root: SCNNode) {
        if root.childNode(withName: "htFNSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softOxerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOxerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOxerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNSBase(on root: SCNNode) {
        if root.childNode(withName: "htFNSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOxerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOxerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOxerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
