import SceneKit
import UIKit

/// Soft HT SoftFarrierPullerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierPullerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMRBlooms(on: root)
        addHMRStems(on: root)
        addHMRLeaves(on: root)
        addHMRBees(on: root)
        addHMRDew(on: root)
        addHMRGrass(on: root)
        addHMRButterfly(on: root)
        addHMRStone(on: root)
        addHMRSoil(on: root)
        addHMRCloth(on: root)
        addHMRBase(on: root)
        addHMRShadow(on: root)
        polishSoftFarrierPullerMossCrestMaterials(on: root)
    }

    private static func addHMRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierPullerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMRStems(on root: SCNNode) {
        if root.childNode(withName: "htHMRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierPullerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierPullerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMRBees(on root: SCNNode) {
        if root.childNode(withName: "htHMRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierPullerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMRDew(on root: SCNNode) {
        if root.childNode(withName: "htHMRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierPullerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierPullerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierPullerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMRStone(on root: SCNNode) {
        if root.childNode(withName: "htHMRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierPullerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierPullerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierPullerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMRBase(on root: SCNNode) {
        if root.childNode(withName: "htHMRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierPullerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFarrierPullerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierPullerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
