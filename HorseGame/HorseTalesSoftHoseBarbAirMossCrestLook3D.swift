import SceneKit
import UIKit

/// Soft HT SoftHoseBarbAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoseBarbAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMSBlooms(on: root)
        addEMSStems(on: root)
        addEMSLeaves(on: root)
        addEMSBees(on: root)
        addEMSDew(on: root)
        addEMSGrass(on: root)
        addEMSButterfly(on: root)
        addEMSStone(on: root)
        addEMSSoil(on: root)
        addEMSCloth(on: root)
        addEMSBase(on: root)
        addEMSShadow(on: root)
        polishSoftHoseBarbAirMossCrestMaterials(on: root)
    }

    private static func addEMSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoseBarbAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMSStems(on root: SCNNode) {
        if root.childNode(withName: "htEMSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoseBarbAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoseBarbAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMSBees(on root: SCNNode) {
        if root.childNode(withName: "htEMSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoseBarbAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMSDew(on root: SCNNode) {
        if root.childNode(withName: "htEMSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoseBarbAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMSGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoseBarbAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoseBarbAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMSStone(on root: SCNNode) {
        if root.childNode(withName: "htEMSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoseBarbAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMSSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoseBarbAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMSCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoseBarbAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMSBase(on root: SCNNode) {
        if root.childNode(withName: "htEMSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoseBarbAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMSShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoseBarbAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoseBarbAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
