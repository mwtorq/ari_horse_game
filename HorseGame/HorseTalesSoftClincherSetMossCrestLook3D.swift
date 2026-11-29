import SceneKit
import UIKit

/// Soft HT SoftClincherSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClincherSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCSBlooms(on: root)
        addCCSStems(on: root)
        addCCSLeaves(on: root)
        addCCSBees(on: root)
        addCCSDew(on: root)
        addCCSGrass(on: root)
        addCCSButterfly(on: root)
        addCCSStone(on: root)
        addCCSSoil(on: root)
        addCCSCloth(on: root)
        addCCSBase(on: root)
        addCCSShadow(on: root)
        polishSoftClincherSetMossCrestMaterials(on: root)
    }

    private static func addCCSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCSBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softClincherSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCSStems(on root: SCNNode) {
        if root.childNode(withName: "htCCSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCSStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softClincherSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCSLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softClincherSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCSBees(on root: SCNNode) {
        if root.childNode(withName: "htCCSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCSBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softClincherSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCSDew(on root: SCNNode) {
        if root.childNode(withName: "htCCSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCSDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softClincherSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCSGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softClincherSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCSButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softClincherSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCSStone(on root: SCNNode) {
        if root.childNode(withName: "htCCSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCSStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softClincherSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCSSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClincherSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCSCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClincherSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCSBase(on root: SCNNode) {
        if root.childNode(withName: "htCCSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCSBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClincherSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCSShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softClincherSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClincherSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
