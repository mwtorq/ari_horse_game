import SceneKit
import UIKit

/// Soft HT SoftSpurPairBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurPairBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICDBlooms(on: root)
        addICDStems(on: root)
        addICDLeaves(on: root)
        addICDBees(on: root)
        addICDDew(on: root)
        addICDGrass(on: root)
        addICDButterfly(on: root)
        addICDStone(on: root)
        addICDSoil(on: root)
        addICDCloth(on: root)
        addICDBase(on: root)
        addICDShadow(on: root)
        polishSoftSpurPairBarnMossCrestMaterials(on: root)
    }

    private static func addICDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurPairBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICDStems(on root: SCNNode) {
        if root.childNode(withName: "htICDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurPairBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurPairBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICDBees(on root: SCNNode) {
        if root.childNode(withName: "htICDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurPairBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICDDew(on root: SCNNode) {
        if root.childNode(withName: "htICDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurPairBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICDGrass(on root: SCNNode) {
        if root.childNode(withName: "htICDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurPairBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurPairBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICDStone(on root: SCNNode) {
        if root.childNode(withName: "htICDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurPairBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICDSoil(on root: SCNNode) {
        if root.childNode(withName: "htICDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpurPairBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICDCloth(on root: SCNNode) {
        if root.childNode(withName: "htICDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpurPairBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICDBase(on root: SCNNode) {
        if root.childNode(withName: "htICDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpurPairBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICDShadow(on root: SCNNode) {
        if root.childNode(withName: "htICDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpurPairBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurPairBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
