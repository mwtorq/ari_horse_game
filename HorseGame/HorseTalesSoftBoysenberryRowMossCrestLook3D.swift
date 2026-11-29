import SceneKit
import UIKit

/// Soft HT SoftBoysenberryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoysenberryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKVBlooms(on: root)
        addAKVStems(on: root)
        addAKVLeaves(on: root)
        addAKVBees(on: root)
        addAKVDew(on: root)
        addAKVGrass(on: root)
        addAKVButterfly(on: root)
        addAKVStone(on: root)
        addAKVSoil(on: root)
        addAKVCloth(on: root)
        addAKVBase(on: root)
        addAKVShadow(on: root)
        polishSoftBoysenberryRowMossCrestMaterials(on: root)
    }

    private static func addAKVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKVBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoysenberryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKVStems(on root: SCNNode) {
        if root.childNode(withName: "htAKVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKVStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoysenberryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKVLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoysenberryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKVBees(on root: SCNNode) {
        if root.childNode(withName: "htAKVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKVBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoysenberryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKVDew(on root: SCNNode) {
        if root.childNode(withName: "htAKVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKVDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoysenberryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKVGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKVGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoysenberryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKVButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoysenberryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKVStone(on root: SCNNode) {
        if root.childNode(withName: "htAKVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKVStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoysenberryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKVSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKVSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBoysenberryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKVCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKVCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBoysenberryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKVBase(on root: SCNNode) {
        if root.childNode(withName: "htAKVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKVBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBoysenberryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKVShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKVShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBoysenberryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoysenberryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
