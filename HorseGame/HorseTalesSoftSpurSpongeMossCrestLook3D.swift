import SceneKit
import UIKit

/// Soft HT SoftSpurSpongeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurSpongeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBSBlooms(on: root)
        addIBSStems(on: root)
        addIBSLeaves(on: root)
        addIBSBees(on: root)
        addIBSDew(on: root)
        addIBSGrass(on: root)
        addIBSButterfly(on: root)
        addIBSStone(on: root)
        addIBSSoil(on: root)
        addIBSCloth(on: root)
        addIBSBase(on: root)
        addIBSShadow(on: root)
        polishSoftSpurSpongeMossCrestMaterials(on: root)
    }

    private static func addIBSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurSpongeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBSStems(on root: SCNNode) {
        if root.childNode(withName: "htIBSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurSpongeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurSpongeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBSBees(on root: SCNNode) {
        if root.childNode(withName: "htIBSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurSpongeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBSDew(on root: SCNNode) {
        if root.childNode(withName: "htIBSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurSpongeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBSGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurSpongeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurSpongeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBSStone(on root: SCNNode) {
        if root.childNode(withName: "htIBSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurSpongeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBSSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpurSpongeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBSCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpurSpongeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBSBase(on root: SCNNode) {
        if root.childNode(withName: "htIBSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpurSpongeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBSShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpurSpongeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurSpongeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
