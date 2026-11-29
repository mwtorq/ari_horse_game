import SceneKit
import UIKit

/// Soft HT SoftGloveRightBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveRightBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIERBlooms(on: root)
        addIERStems(on: root)
        addIERLeaves(on: root)
        addIERBees(on: root)
        addIERDew(on: root)
        addIERGrass(on: root)
        addIERButterfly(on: root)
        addIERStone(on: root)
        addIERSoil(on: root)
        addIERCloth(on: root)
        addIERBase(on: root)
        addIERShadow(on: root)
        polishSoftGloveRightBarnMossCrestMaterials(on: root)
    }

    private static func addIERBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIERBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIERBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveRightBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIERStems(on root: SCNNode) {
        if root.childNode(withName: "htIERStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIERStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveRightBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIERLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIERLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIERLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveRightBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIERBees(on root: SCNNode) {
        if root.childNode(withName: "htIERBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIERBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveRightBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIERDew(on root: SCNNode) {
        if root.childNode(withName: "htIERDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIERDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveRightBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIERGrass(on root: SCNNode) {
        if root.childNode(withName: "htIERGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIERGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveRightBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIERButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIERButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIERButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveRightBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIERStone(on root: SCNNode) {
        if root.childNode(withName: "htIERStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIERStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveRightBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIERSoil(on root: SCNNode) {
        if root.childNode(withName: "htIERSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIERSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGloveRightBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIERCloth(on root: SCNNode) {
        if root.childNode(withName: "htIERCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIERCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGloveRightBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIERBase(on root: SCNNode) {
        if root.childNode(withName: "htIERBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIERBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGloveRightBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIERShadow(on root: SCNNode) {
        if root.childNode(withName: "htIERShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIERShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGloveRightBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveRightBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
