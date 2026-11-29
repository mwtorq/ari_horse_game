import SceneKit
import UIKit

/// Soft HT SoftBridlePegMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridlePegMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOSBlooms(on: root)
        addHOSStems(on: root)
        addHOSLeaves(on: root)
        addHOSBees(on: root)
        addHOSDew(on: root)
        addHOSGrass(on: root)
        addHOSButterfly(on: root)
        addHOSStone(on: root)
        addHOSSoil(on: root)
        addHOSCloth(on: root)
        addHOSBase(on: root)
        addHOSShadow(on: root)
        polishSoftBridlePegMossCrestMaterials(on: root)
    }

    private static func addHOSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridlePegMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOSStems(on root: SCNNode) {
        if root.childNode(withName: "htHOSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridlePegMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridlePegMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOSBees(on root: SCNNode) {
        if root.childNode(withName: "htHOSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridlePegMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOSDew(on root: SCNNode) {
        if root.childNode(withName: "htHOSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridlePegMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridlePegMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridlePegMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOSStone(on root: SCNNode) {
        if root.childNode(withName: "htHOSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridlePegMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHOSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBridlePegMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHOSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBridlePegMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOSBase(on root: SCNNode) {
        if root.childNode(withName: "htHOSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBridlePegMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBridlePegMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridlePegMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
