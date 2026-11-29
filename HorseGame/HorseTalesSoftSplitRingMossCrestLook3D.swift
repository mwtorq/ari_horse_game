import SceneKit
import UIKit

/// Soft HT SoftSplitRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSplitRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOSBlooms(on: root)
        addCOSStems(on: root)
        addCOSLeaves(on: root)
        addCOSBees(on: root)
        addCOSDew(on: root)
        addCOSGrass(on: root)
        addCOSButterfly(on: root)
        addCOSStone(on: root)
        addCOSSoil(on: root)
        addCOSCloth(on: root)
        addCOSBase(on: root)
        addCOSShadow(on: root)
        polishSoftSplitRingMossCrestMaterials(on: root)
    }

    private static func addCOSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOSBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSplitRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOSStems(on root: SCNNode) {
        if root.childNode(withName: "htCOSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOSStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSplitRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOSLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSplitRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOSBees(on root: SCNNode) {
        if root.childNode(withName: "htCOSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOSBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSplitRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOSDew(on root: SCNNode) {
        if root.childNode(withName: "htCOSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOSDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSplitRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOSGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSplitRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOSButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSplitRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOSStone(on root: SCNNode) {
        if root.childNode(withName: "htCOSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOSStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSplitRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOSSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSplitRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOSCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSplitRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOSBase(on root: SCNNode) {
        if root.childNode(withName: "htCOSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOSBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSplitRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOSShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSplitRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSplitRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
