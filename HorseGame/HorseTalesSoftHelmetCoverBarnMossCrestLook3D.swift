import SceneKit
import UIKit

/// Soft HT SoftHelmetCoverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetCoverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKMBlooms(on: root)
        addFKMStems(on: root)
        addFKMLeaves(on: root)
        addFKMBees(on: root)
        addFKMDew(on: root)
        addFKMGrass(on: root)
        addFKMButterfly(on: root)
        addFKMStone(on: root)
        addFKMSoil(on: root)
        addFKMCloth(on: root)
        addFKMBase(on: root)
        addFKMShadow(on: root)
        polishSoftHelmetCoverBarnMossCrestMaterials(on: root)
    }

    private static func addFKMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetCoverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKMStems(on root: SCNNode) {
        if root.childNode(withName: "htFKMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetCoverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetCoverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKMBees(on root: SCNNode) {
        if root.childNode(withName: "htFKMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetCoverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKMDew(on root: SCNNode) {
        if root.childNode(withName: "htFKMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetCoverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetCoverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetCoverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKMStone(on root: SCNNode) {
        if root.childNode(withName: "htFKMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetCoverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHelmetCoverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHelmetCoverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKMBase(on root: SCNNode) {
        if root.childNode(withName: "htFKMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHelmetCoverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHelmetCoverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetCoverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
