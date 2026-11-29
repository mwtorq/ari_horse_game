import SceneKit
import UIKit

/// Soft HT SoftFluVacMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFluVacMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKMBlooms(on: root)
        addCKMStems(on: root)
        addCKMLeaves(on: root)
        addCKMBees(on: root)
        addCKMDew(on: root)
        addCKMGrass(on: root)
        addCKMButterfly(on: root)
        addCKMStone(on: root)
        addCKMSoil(on: root)
        addCKMCloth(on: root)
        addCKMBase(on: root)
        addCKMShadow(on: root)
        polishSoftFluVacMossCrestMaterials(on: root)
    }

    private static func addCKMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFluVacMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKMStems(on root: SCNNode) {
        if root.childNode(withName: "htCKMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFluVacMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFluVacMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKMBees(on root: SCNNode) {
        if root.childNode(withName: "htCKMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFluVacMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKMDew(on root: SCNNode) {
        if root.childNode(withName: "htCKMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFluVacMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFluVacMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFluVacMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKMStone(on root: SCNNode) {
        if root.childNode(withName: "htCKMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFluVacMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFluVacMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFluVacMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKMBase(on root: SCNNode) {
        if root.childNode(withName: "htCKMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFluVacMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFluVacMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFluVacMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
