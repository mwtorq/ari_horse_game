import SceneKit
import UIKit

/// Soft HT SoftBitRackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitRackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZLBlooms(on: root)
        addHZLStems(on: root)
        addHZLLeaves(on: root)
        addHZLBees(on: root)
        addHZLDew(on: root)
        addHZLGrass(on: root)
        addHZLButterfly(on: root)
        addHZLStone(on: root)
        addHZLSoil(on: root)
        addHZLCloth(on: root)
        addHZLBase(on: root)
        addHZLShadow(on: root)
        polishSoftBitRackBarnMossCrestMaterials(on: root)
    }

    private static func addHZLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitRackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZLStems(on root: SCNNode) {
        if root.childNode(withName: "htHZLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitRackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitRackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZLBees(on root: SCNNode) {
        if root.childNode(withName: "htHZLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitRackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZLDew(on root: SCNNode) {
        if root.childNode(withName: "htHZLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitRackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitRackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitRackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZLStone(on root: SCNNode) {
        if root.childNode(withName: "htHZLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitRackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBitRackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBitRackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZLBase(on root: SCNNode) {
        if root.childNode(withName: "htHZLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBitRackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBitRackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitRackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
