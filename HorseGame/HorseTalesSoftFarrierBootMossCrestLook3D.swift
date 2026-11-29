import SceneKit
import UIKit

/// Soft HT SoftFarrierBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNCBlooms(on: root)
        addHNCStems(on: root)
        addHNCLeaves(on: root)
        addHNCBees(on: root)
        addHNCDew(on: root)
        addHNCGrass(on: root)
        addHNCButterfly(on: root)
        addHNCStone(on: root)
        addHNCSoil(on: root)
        addHNCCloth(on: root)
        addHNCBase(on: root)
        addHNCShadow(on: root)
        polishSoftFarrierBootMossCrestMaterials(on: root)
    }

    private static func addHNCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNCStems(on root: SCNNode) {
        if root.childNode(withName: "htHNCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNCBees(on root: SCNNode) {
        if root.childNode(withName: "htHNCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNCDew(on root: SCNNode) {
        if root.childNode(withName: "htHNCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNCStone(on root: SCNNode) {
        if root.childNode(withName: "htHNCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFarrierBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFarrierBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNCBase(on root: SCNNode) {
        if root.childNode(withName: "htHNCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFarrierBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFarrierBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
