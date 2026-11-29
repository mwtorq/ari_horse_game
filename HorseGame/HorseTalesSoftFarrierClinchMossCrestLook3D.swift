import SceneKit
import UIKit

/// Soft HT SoftFarrierClinchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierClinchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMSBlooms(on: root)
        addHMSStems(on: root)
        addHMSLeaves(on: root)
        addHMSBees(on: root)
        addHMSDew(on: root)
        addHMSGrass(on: root)
        addHMSButterfly(on: root)
        addHMSStone(on: root)
        addHMSSoil(on: root)
        addHMSCloth(on: root)
        addHMSBase(on: root)
        addHMSShadow(on: root)
        polishSoftFarrierClinchMossCrestMaterials(on: root)
    }

    private static func addHMSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierClinchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMSStems(on root: SCNNode) {
        if root.childNode(withName: "htHMSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierClinchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierClinchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMSBees(on root: SCNNode) {
        if root.childNode(withName: "htHMSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierClinchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMSDew(on root: SCNNode) {
        if root.childNode(withName: "htHMSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierClinchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierClinchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierClinchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMSStone(on root: SCNNode) {
        if root.childNode(withName: "htHMSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierClinchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFarrierClinchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFarrierClinchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMSBase(on root: SCNNode) {
        if root.childNode(withName: "htHMSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFarrierClinchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFarrierClinchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierClinchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
