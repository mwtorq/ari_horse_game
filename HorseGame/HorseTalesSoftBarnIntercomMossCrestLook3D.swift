import SceneKit
import UIKit

/// Soft HT SoftBarnIntercomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnIntercomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPSBlooms(on: root)
        addGPSStems(on: root)
        addGPSLeaves(on: root)
        addGPSBees(on: root)
        addGPSDew(on: root)
        addGPSGrass(on: root)
        addGPSButterfly(on: root)
        addGPSStone(on: root)
        addGPSSoil(on: root)
        addGPSCloth(on: root)
        addGPSBase(on: root)
        addGPSShadow(on: root)
        polishSoftBarnIntercomMossCrestMaterials(on: root)
    }

    private static func addGPSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnIntercomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPSStems(on root: SCNNode) {
        if root.childNode(withName: "htGPSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnIntercomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnIntercomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPSBees(on root: SCNNode) {
        if root.childNode(withName: "htGPSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnIntercomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPSDew(on root: SCNNode) {
        if root.childNode(withName: "htGPSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnIntercomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnIntercomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnIntercomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPSStone(on root: SCNNode) {
        if root.childNode(withName: "htGPSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnIntercomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnIntercomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnIntercomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPSBase(on root: SCNNode) {
        if root.childNode(withName: "htGPSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnIntercomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnIntercomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnIntercomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
