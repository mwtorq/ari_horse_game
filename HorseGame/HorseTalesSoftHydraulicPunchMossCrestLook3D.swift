import SceneKit
import UIKit

/// Soft HT SoftHydraulicPunchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHydraulicPunchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWFBlooms(on: root)
        addEWFStems(on: root)
        addEWFLeaves(on: root)
        addEWFBees(on: root)
        addEWFDew(on: root)
        addEWFGrass(on: root)
        addEWFButterfly(on: root)
        addEWFStone(on: root)
        addEWFSoil(on: root)
        addEWFCloth(on: root)
        addEWFBase(on: root)
        addEWFShadow(on: root)
        polishSoftHydraulicPunchMossCrestMaterials(on: root)
    }

    private static func addEWFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softHydraulicPunchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWFStems(on root: SCNNode) {
        if root.childNode(withName: "htEWFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softHydraulicPunchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softHydraulicPunchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWFBees(on root: SCNNode) {
        if root.childNode(withName: "htEWFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softHydraulicPunchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWFDew(on root: SCNNode) {
        if root.childNode(withName: "htEWFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softHydraulicPunchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWFGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softHydraulicPunchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softHydraulicPunchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWFStone(on root: SCNNode) {
        if root.childNode(withName: "htEWFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softHydraulicPunchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWFSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHydraulicPunchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWFCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHydraulicPunchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWFBase(on root: SCNNode) {
        if root.childNode(withName: "htEWFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHydraulicPunchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWFShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHydraulicPunchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHydraulicPunchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
