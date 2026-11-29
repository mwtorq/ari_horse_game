import SceneKit
import UIKit

/// Soft HT SoftArugulaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArugulaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAIFBlooms(on: root)
        addAIFStems(on: root)
        addAIFLeaves(on: root)
        addAIFBees(on: root)
        addAIFDew(on: root)
        addAIFGrass(on: root)
        addAIFButterfly(on: root)
        addAIFStone(on: root)
        addAIFSoil(on: root)
        addAIFCloth(on: root)
        addAIFBase(on: root)
        addAIFShadow(on: root)
        polishSoftArugulaRowMossCrestMaterials(on: root)
    }

    private static func addAIFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAIFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIFBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softArugulaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIFStems(on root: SCNNode) {
        if root.childNode(withName: "htAIFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIFStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softArugulaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAIFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIFLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softArugulaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAIFBees(on root: SCNNode) {
        if root.childNode(withName: "htAIFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIFBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softArugulaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIFDew(on root: SCNNode) {
        if root.childNode(withName: "htAIFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIFDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softArugulaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAIFGrass(on root: SCNNode) {
        if root.childNode(withName: "htAIFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIFGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softArugulaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAIFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAIFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIFButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softArugulaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIFStone(on root: SCNNode) {
        if root.childNode(withName: "htAIFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIFStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softArugulaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIFSoil(on root: SCNNode) {
        if root.childNode(withName: "htAIFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIFSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArugulaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIFCloth(on root: SCNNode) {
        if root.childNode(withName: "htAIFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIFCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArugulaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIFBase(on root: SCNNode) {
        if root.childNode(withName: "htAIFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIFBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArugulaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIFShadow(on root: SCNNode) {
        if root.childNode(withName: "htAIFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIFShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArugulaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArugulaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
