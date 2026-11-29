import SceneKit
import UIKit

/// Soft HT SoftHelmetPadBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetPadBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICSBlooms(on: root)
        addICSStems(on: root)
        addICSLeaves(on: root)
        addICSBees(on: root)
        addICSDew(on: root)
        addICSGrass(on: root)
        addICSButterfly(on: root)
        addICSStone(on: root)
        addICSSoil(on: root)
        addICSCloth(on: root)
        addICSBase(on: root)
        addICSShadow(on: root)
        polishSoftHelmetPadBarnMossCrestMaterials(on: root)
    }

    private static func addICSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetPadBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICSStems(on root: SCNNode) {
        if root.childNode(withName: "htICSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetPadBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetPadBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICSBees(on root: SCNNode) {
        if root.childNode(withName: "htICSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetPadBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICSDew(on root: SCNNode) {
        if root.childNode(withName: "htICSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetPadBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICSGrass(on root: SCNNode) {
        if root.childNode(withName: "htICSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetPadBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetPadBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICSStone(on root: SCNNode) {
        if root.childNode(withName: "htICSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetPadBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICSSoil(on root: SCNNode) {
        if root.childNode(withName: "htICSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHelmetPadBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICSCloth(on root: SCNNode) {
        if root.childNode(withName: "htICSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHelmetPadBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICSBase(on root: SCNNode) {
        if root.childNode(withName: "htICSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHelmetPadBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICSShadow(on root: SCNNode) {
        if root.childNode(withName: "htICSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHelmetPadBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetPadBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
