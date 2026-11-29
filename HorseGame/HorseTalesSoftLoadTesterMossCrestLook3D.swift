import SceneKit
import UIKit

/// Soft HT SoftLoadTesterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLoadTesterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDIBlooms(on: root)
        addEDIStems(on: root)
        addEDILeaves(on: root)
        addEDIBees(on: root)
        addEDIDew(on: root)
        addEDIGrass(on: root)
        addEDIButterfly(on: root)
        addEDIStone(on: root)
        addEDISoil(on: root)
        addEDICloth(on: root)
        addEDIBase(on: root)
        addEDIShadow(on: root)
        polishSoftLoadTesterMossCrestMaterials(on: root)
    }

    private static func addEDIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLoadTesterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDIStems(on root: SCNNode) {
        if root.childNode(withName: "htEDIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLoadTesterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLoadTesterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDIBees(on root: SCNNode) {
        if root.childNode(withName: "htEDIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLoadTesterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDIDew(on root: SCNNode) {
        if root.childNode(withName: "htEDIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLoadTesterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLoadTesterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLoadTesterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDIStone(on root: SCNNode) {
        if root.childNode(withName: "htEDIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLoadTesterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDISoil(on root: SCNNode) {
        if root.childNode(withName: "htEDISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLoadTesterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDICloth(on root: SCNNode) {
        if root.childNode(withName: "htEDICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLoadTesterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDIBase(on root: SCNNode) {
        if root.childNode(withName: "htEDIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLoadTesterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLoadTesterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLoadTesterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
