import SceneKit
import UIKit

/// Soft HT SoftFarrierTrayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierTrayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNDBlooms(on: root)
        addHNDStems(on: root)
        addHNDLeaves(on: root)
        addHNDBees(on: root)
        addHNDDew(on: root)
        addHNDGrass(on: root)
        addHNDButterfly(on: root)
        addHNDStone(on: root)
        addHNDSoil(on: root)
        addHNDCloth(on: root)
        addHNDBase(on: root)
        addHNDShadow(on: root)
        polishSoftFarrierTrayMossCrestMaterials(on: root)
    }

    private static func addHNDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierTrayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNDStems(on root: SCNNode) {
        if root.childNode(withName: "htHNDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierTrayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierTrayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNDBees(on root: SCNNode) {
        if root.childNode(withName: "htHNDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierTrayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNDDew(on root: SCNNode) {
        if root.childNode(withName: "htHNDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierTrayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierTrayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierTrayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNDStone(on root: SCNNode) {
        if root.childNode(withName: "htHNDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierTrayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFarrierTrayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFarrierTrayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNDBase(on root: SCNNode) {
        if root.childNode(withName: "htHNDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFarrierTrayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFarrierTrayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierTrayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
