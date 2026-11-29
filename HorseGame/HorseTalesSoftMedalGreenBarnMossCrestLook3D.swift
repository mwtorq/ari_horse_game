import SceneKit
import UIKit

/// Soft HT SoftMedalGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQFBlooms(on: root)
        addIQFStems(on: root)
        addIQFLeaves(on: root)
        addIQFBees(on: root)
        addIQFDew(on: root)
        addIQFGrass(on: root)
        addIQFButterfly(on: root)
        addIQFStone(on: root)
        addIQFSoil(on: root)
        addIQFCloth(on: root)
        addIQFBase(on: root)
        addIQFShadow(on: root)
        polishSoftMedalGreenBarnMossCrestMaterials(on: root)
    }

    private static func addIQFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQFStems(on root: SCNNode) {
        if root.childNode(withName: "htIQFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQFBees(on root: SCNNode) {
        if root.childNode(withName: "htIQFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQFDew(on root: SCNNode) {
        if root.childNode(withName: "htIQFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQFStone(on root: SCNNode) {
        if root.childNode(withName: "htIQFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMedalGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMedalGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQFBase(on root: SCNNode) {
        if root.childNode(withName: "htIQFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMedalGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMedalGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
