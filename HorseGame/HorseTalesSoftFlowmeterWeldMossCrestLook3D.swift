import SceneKit
import UIKit

/// Soft HT SoftFlowmeterWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlowmeterWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIFBlooms(on: root)
        addEIFStems(on: root)
        addEIFLeaves(on: root)
        addEIFBees(on: root)
        addEIFDew(on: root)
        addEIFGrass(on: root)
        addEIFButterfly(on: root)
        addEIFStone(on: root)
        addEIFSoil(on: root)
        addEIFCloth(on: root)
        addEIFBase(on: root)
        addEIFShadow(on: root)
        polishSoftFlowmeterWeldMossCrestMaterials(on: root)
    }

    private static func addEIFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlowmeterWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIFStems(on root: SCNNode) {
        if root.childNode(withName: "htEIFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlowmeterWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlowmeterWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIFBees(on root: SCNNode) {
        if root.childNode(withName: "htEIFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlowmeterWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIFDew(on root: SCNNode) {
        if root.childNode(withName: "htEIFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlowmeterWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIFGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlowmeterWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlowmeterWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIFStone(on root: SCNNode) {
        if root.childNode(withName: "htEIFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlowmeterWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIFSoil(on root: SCNNode) {
        if root.childNode(withName: "htEIFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlowmeterWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIFCloth(on root: SCNNode) {
        if root.childNode(withName: "htEIFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlowmeterWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIFBase(on root: SCNNode) {
        if root.childNode(withName: "htEIFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlowmeterWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIFShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlowmeterWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlowmeterWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
