import SceneKit
import UIKit

/// Soft HT SoftConeMandrelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConeMandrelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYFBlooms(on: root)
        addEYFStems(on: root)
        addEYFLeaves(on: root)
        addEYFBees(on: root)
        addEYFDew(on: root)
        addEYFGrass(on: root)
        addEYFButterfly(on: root)
        addEYFStone(on: root)
        addEYFSoil(on: root)
        addEYFCloth(on: root)
        addEYFBase(on: root)
        addEYFShadow(on: root)
        polishSoftConeMandrelMossCrestMaterials(on: root)
    }

    private static func addEYFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softConeMandrelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYFStems(on root: SCNNode) {
        if root.childNode(withName: "htEYFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softConeMandrelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softConeMandrelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYFBees(on root: SCNNode) {
        if root.childNode(withName: "htEYFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softConeMandrelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYFDew(on root: SCNNode) {
        if root.childNode(withName: "htEYFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softConeMandrelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYFGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softConeMandrelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softConeMandrelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYFStone(on root: SCNNode) {
        if root.childNode(withName: "htEYFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softConeMandrelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYFSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConeMandrelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYFCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConeMandrelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYFBase(on root: SCNNode) {
        if root.childNode(withName: "htEYFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConeMandrelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYFShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConeMandrelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConeMandrelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
