import SceneKit
import UIKit

/// Soft HT SoftNarrowleafBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNarrowleafBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addNrbBlooms(on: root)
        addNrbStems(on: root)
        addNrbLeaves(on: root)
        addNrbBees(on: root)
        addNrbDew(on: root)
        addNrbGrass(on: root)
        addNrbButterfly(on: root)
        addNrbStone(on: root)
        addNrbSoil(on: root)
        addNrbCloth(on: root)
        addNrbBase(on: root)
        addNrbShadow(on: root)
        polishSoftNarrowleafBloomMaterials(on: root)
    }

    private static func addNrbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNrbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNarrowleafBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNrbStems(on root: SCNNode) {
        if root.childNode(withName: "htNrbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNarrowleafBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNrbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNrbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNarrowleafBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.43)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNrbBees(on root: SCNNode) {
        if root.childNode(withName: "htNrbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNarrowleafBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.58)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNrbDew(on root: SCNNode) {
        if root.childNode(withName: "htNrbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNarrowleafBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.53)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNrbGrass(on root: SCNNode) {
        if root.childNode(withName: "htNrbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNarrowleafBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.38)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNrbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNrbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNarrowleafBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNrbStone(on root: SCNNode) {
        if root.childNode(withName: "htNrbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNarrowleafBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.63)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNrbSoil(on root: SCNNode) {
        if root.childNode(withName: "htNrbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNarrowleafBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNrbCloth(on root: SCNNode) {
        if root.childNode(withName: "htNrbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNarrowleafBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNrbBase(on root: SCNNode) {
        if root.childNode(withName: "htNrbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNarrowleafBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNrbShadow(on root: SCNNode) {
        if root.childNode(withName: "htNrbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNrbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNarrowleafBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNarrowleafBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
