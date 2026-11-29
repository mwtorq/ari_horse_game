import SceneKit
import UIKit

/// Soft HT SoftFarrierTongMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierTongMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMOBlooms(on: root)
        addHMOStems(on: root)
        addHMOLeaves(on: root)
        addHMOBees(on: root)
        addHMODew(on: root)
        addHMOGrass(on: root)
        addHMOButterfly(on: root)
        addHMOStone(on: root)
        addHMOSoil(on: root)
        addHMOCloth(on: root)
        addHMOBase(on: root)
        addHMOShadow(on: root)
        polishSoftFarrierTongMossCrestMaterials(on: root)
    }

    private static func addHMOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierTongMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMOStems(on root: SCNNode) {
        if root.childNode(withName: "htHMOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierTongMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierTongMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMOBees(on root: SCNNode) {
        if root.childNode(withName: "htHMOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierTongMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMODew(on root: SCNNode) {
        if root.childNode(withName: "htHMODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierTongMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierTongMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierTongMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMOStone(on root: SCNNode) {
        if root.childNode(withName: "htHMOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierTongMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFarrierTongMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFarrierTongMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMOBase(on root: SCNNode) {
        if root.childNode(withName: "htHMOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFarrierTongMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFarrierTongMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierTongMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
