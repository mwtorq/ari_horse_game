import SceneKit
import UIKit

/// Soft HT SoftCanadaThistleBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanadaThistleBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addCtbBlooms(on: root)
        addCtbStems(on: root)
        addCtbLeaves(on: root)
        addCtbBees(on: root)
        addCtbDew(on: root)
        addCtbGrass(on: root)
        addCtbButterfly(on: root)
        addCtbStone(on: root)
        addCtbSoil(on: root)
        addCtbCloth(on: root)
        addCtbBase(on: root)
        addCtbShadow(on: root)
        polishSoftCanadaThistleBloomMaterials(on: root)
    }

    private static func addCtbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCtbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanadaThistleBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtbStems(on root: SCNNode) {
        if root.childNode(withName: "htCtbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanadaThistleBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCtbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanadaThistleBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.49)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCtbBees(on root: SCNNode) {
        if root.childNode(withName: "htCtbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanadaThistleBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtbDew(on root: SCNNode) {
        if root.childNode(withName: "htCtbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanadaThistleBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.59)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCtbGrass(on root: SCNNode) {
        if root.childNode(withName: "htCtbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanadaThistleBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.44)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCtbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCtbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanadaThistleBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtbStone(on root: SCNNode) {
        if root.childNode(withName: "htCtbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanadaThistleBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.69)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtbSoil(on root: SCNNode) {
        if root.childNode(withName: "htCtbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCanadaThistleBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtbCloth(on root: SCNNode) {
        if root.childNode(withName: "htCtbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCanadaThistleBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtbBase(on root: SCNNode) {
        if root.childNode(withName: "htCtbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCanadaThistleBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtbShadow(on root: SCNNode) {
        if root.childNode(withName: "htCtbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCanadaThistleBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanadaThistleBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
