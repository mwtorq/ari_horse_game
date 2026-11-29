import SceneKit
import UIKit

/// Soft HT SoftBootPullBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootPullBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFYBlooms(on: root)
        addIFYStems(on: root)
        addIFYLeaves(on: root)
        addIFYBees(on: root)
        addIFYDew(on: root)
        addIFYGrass(on: root)
        addIFYButterfly(on: root)
        addIFYStone(on: root)
        addIFYSoil(on: root)
        addIFYCloth(on: root)
        addIFYBase(on: root)
        addIFYShadow(on: root)
        polishSoftBootPullBarnMossCrestMaterials(on: root)
    }

    private static func addIFYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootPullBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFYStems(on root: SCNNode) {
        if root.childNode(withName: "htIFYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootPullBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootPullBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFYBees(on root: SCNNode) {
        if root.childNode(withName: "htIFYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootPullBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFYDew(on root: SCNNode) {
        if root.childNode(withName: "htIFYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootPullBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFYGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootPullBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootPullBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFYStone(on root: SCNNode) {
        if root.childNode(withName: "htIFYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootPullBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFYSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootPullBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFYCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootPullBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFYBase(on root: SCNNode) {
        if root.childNode(withName: "htIFYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootPullBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFYShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootPullBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootPullBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
