import SceneKit
import UIKit

/// Soft HT SoftBitlessBridleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitlessBridleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIMBlooms(on: root)
        addFIMStems(on: root)
        addFIMLeaves(on: root)
        addFIMBees(on: root)
        addFIMDew(on: root)
        addFIMGrass(on: root)
        addFIMButterfly(on: root)
        addFIMStone(on: root)
        addFIMSoil(on: root)
        addFIMCloth(on: root)
        addFIMBase(on: root)
        addFIMShadow(on: root)
        polishSoftBitlessBridleMossCrestMaterials(on: root)
    }

    private static func addFIMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitlessBridleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIMStems(on root: SCNNode) {
        if root.childNode(withName: "htFIMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitlessBridleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitlessBridleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIMBees(on root: SCNNode) {
        if root.childNode(withName: "htFIMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitlessBridleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIMDew(on root: SCNNode) {
        if root.childNode(withName: "htFIMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitlessBridleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitlessBridleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitlessBridleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIMStone(on root: SCNNode) {
        if root.childNode(withName: "htFIMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitlessBridleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFIMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitlessBridleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFIMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitlessBridleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIMBase(on root: SCNNode) {
        if root.childNode(withName: "htFIMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitlessBridleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBitlessBridleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitlessBridleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
