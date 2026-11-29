import SceneKit
import UIKit

/// Soft HT SoftCanSpoutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanSpoutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPRBlooms(on: root)
        addEPRStems(on: root)
        addEPRLeaves(on: root)
        addEPRBees(on: root)
        addEPRDew(on: root)
        addEPRGrass(on: root)
        addEPRButterfly(on: root)
        addEPRStone(on: root)
        addEPRSoil(on: root)
        addEPRCloth(on: root)
        addEPRBase(on: root)
        addEPRShadow(on: root)
        polishSoftCanSpoutMossCrestMaterials(on: root)
    }

    private static func addEPRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanSpoutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPRStems(on root: SCNNode) {
        if root.childNode(withName: "htEPRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanSpoutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanSpoutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPRBees(on root: SCNNode) {
        if root.childNode(withName: "htEPRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanSpoutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPRDew(on root: SCNNode) {
        if root.childNode(withName: "htEPRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanSpoutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPRGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanSpoutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanSpoutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPRStone(on root: SCNNode) {
        if root.childNode(withName: "htEPRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanSpoutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPRSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCanSpoutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPRCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCanSpoutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPRBase(on root: SCNNode) {
        if root.childNode(withName: "htEPRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCanSpoutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPRShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCanSpoutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanSpoutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
