import SceneKit
import UIKit

/// Soft HT SoftSpurClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICGBlooms(on: root)
        addICGStems(on: root)
        addICGLeaves(on: root)
        addICGBees(on: root)
        addICGDew(on: root)
        addICGGrass(on: root)
        addICGButterfly(on: root)
        addICGStone(on: root)
        addICGSoil(on: root)
        addICGCloth(on: root)
        addICGBase(on: root)
        addICGShadow(on: root)
        polishSoftSpurClipBarnMossCrestMaterials(on: root)
    }

    private static func addICGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICGStems(on root: SCNNode) {
        if root.childNode(withName: "htICGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICGBees(on root: SCNNode) {
        if root.childNode(withName: "htICGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICGDew(on root: SCNNode) {
        if root.childNode(withName: "htICGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICGGrass(on root: SCNNode) {
        if root.childNode(withName: "htICGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICGStone(on root: SCNNode) {
        if root.childNode(withName: "htICGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICGSoil(on root: SCNNode) {
        if root.childNode(withName: "htICGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpurClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICGCloth(on root: SCNNode) {
        if root.childNode(withName: "htICGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpurClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICGBase(on root: SCNNode) {
        if root.childNode(withName: "htICGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpurClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICGShadow(on root: SCNNode) {
        if root.childNode(withName: "htICGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpurClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
