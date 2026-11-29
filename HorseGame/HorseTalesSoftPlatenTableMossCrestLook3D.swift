import SceneKit
import UIKit

/// Soft HT SoftPlatenTableMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlatenTableMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJSBlooms(on: root)
        addEJSStems(on: root)
        addEJSLeaves(on: root)
        addEJSBees(on: root)
        addEJSDew(on: root)
        addEJSGrass(on: root)
        addEJSButterfly(on: root)
        addEJSStone(on: root)
        addEJSSoil(on: root)
        addEJSCloth(on: root)
        addEJSBase(on: root)
        addEJSShadow(on: root)
        polishSoftPlatenTableMossCrestMaterials(on: root)
    }

    private static func addEJSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlatenTableMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJSStems(on root: SCNNode) {
        if root.childNode(withName: "htEJSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlatenTableMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlatenTableMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJSBees(on root: SCNNode) {
        if root.childNode(withName: "htEJSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlatenTableMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJSDew(on root: SCNNode) {
        if root.childNode(withName: "htEJSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlatenTableMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJSGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlatenTableMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlatenTableMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJSStone(on root: SCNNode) {
        if root.childNode(withName: "htEJSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlatenTableMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJSSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlatenTableMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJSCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlatenTableMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJSBase(on root: SCNNode) {
        if root.childNode(withName: "htEJSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlatenTableMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJSShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlatenTableMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlatenTableMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
