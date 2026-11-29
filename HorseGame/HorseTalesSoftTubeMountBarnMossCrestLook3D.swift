import SceneKit
import UIKit

/// Soft HT SoftTubeMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSCBlooms(on: root)
        addJSCStems(on: root)
        addJSCLeaves(on: root)
        addJSCBees(on: root)
        addJSCDew(on: root)
        addJSCGrass(on: root)
        addJSCButterfly(on: root)
        addJSCStone(on: root)
        addJSCSoil(on: root)
        addJSCCloth(on: root)
        addJSCBase(on: root)
        addJSCShadow(on: root)
        polishSoftTubeMountBarnMossCrestMaterials(on: root)
    }

    private static func addJSCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSCStems(on root: SCNNode) {
        if root.childNode(withName: "htJSCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSCBees(on root: SCNNode) {
        if root.childNode(withName: "htJSCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSCDew(on root: SCNNode) {
        if root.childNode(withName: "htJSCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSCStone(on root: SCNNode) {
        if root.childNode(withName: "htJSCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTubeMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTubeMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSCBase(on root: SCNNode) {
        if root.childNode(withName: "htJSCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTubeMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTubeMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
