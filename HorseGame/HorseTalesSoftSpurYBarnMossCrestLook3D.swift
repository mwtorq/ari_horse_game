import SceneKit
import UIKit

/// Soft HT SoftSpurYBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurYBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICLBlooms(on: root)
        addICLStems(on: root)
        addICLLeaves(on: root)
        addICLBees(on: root)
        addICLDew(on: root)
        addICLGrass(on: root)
        addICLButterfly(on: root)
        addICLStone(on: root)
        addICLSoil(on: root)
        addICLCloth(on: root)
        addICLBase(on: root)
        addICLShadow(on: root)
        polishSoftSpurYBarnMossCrestMaterials(on: root)
    }

    private static func addICLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurYBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICLStems(on root: SCNNode) {
        if root.childNode(withName: "htICLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurYBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurYBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICLBees(on root: SCNNode) {
        if root.childNode(withName: "htICLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurYBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICLDew(on root: SCNNode) {
        if root.childNode(withName: "htICLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurYBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICLGrass(on root: SCNNode) {
        if root.childNode(withName: "htICLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurYBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurYBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICLStone(on root: SCNNode) {
        if root.childNode(withName: "htICLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurYBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICLSoil(on root: SCNNode) {
        if root.childNode(withName: "htICLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurYBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICLCloth(on root: SCNNode) {
        if root.childNode(withName: "htICLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurYBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICLBase(on root: SCNNode) {
        if root.childNode(withName: "htICLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurYBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICLShadow(on root: SCNNode) {
        if root.childNode(withName: "htICLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpurYBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurYBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
