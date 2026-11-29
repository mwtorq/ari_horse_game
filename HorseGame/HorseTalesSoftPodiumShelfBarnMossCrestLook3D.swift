import SceneKit
import UIKit

/// Soft HT SoftPodiumShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPodiumShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZFBlooms(on: root)
        addIZFStems(on: root)
        addIZFLeaves(on: root)
        addIZFBees(on: root)
        addIZFDew(on: root)
        addIZFGrass(on: root)
        addIZFButterfly(on: root)
        addIZFStone(on: root)
        addIZFSoil(on: root)
        addIZFCloth(on: root)
        addIZFBase(on: root)
        addIZFShadow(on: root)
        polishSoftPodiumShelfBarnMossCrestMaterials(on: root)
    }

    private static func addIZFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPodiumShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZFStems(on root: SCNNode) {
        if root.childNode(withName: "htIZFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPodiumShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPodiumShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZFBees(on root: SCNNode) {
        if root.childNode(withName: "htIZFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPodiumShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZFDew(on root: SCNNode) {
        if root.childNode(withName: "htIZFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPodiumShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPodiumShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPodiumShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZFStone(on root: SCNNode) {
        if root.childNode(withName: "htIZFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPodiumShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPodiumShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPodiumShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZFBase(on root: SCNNode) {
        if root.childNode(withName: "htIZFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPodiumShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPodiumShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPodiumShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
